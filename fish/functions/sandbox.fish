function sandbox --wraps='aws ssm start-session --target i-095912326dd62c60a' --description 'alias sandbox=aws ssm start-session --target i-095912326dd62c60a'
  aws ssm start-session --target i-095912326dd62c60a $argv
        
end
