From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Wed, 13 Mar 2019 10:33:42 +0000
Message-ID: <57566.c472367445@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-472367445
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18.09 the netstat output is like this instead:
```$ netstat -nlp
[snip]
tcp        0      0 172.20.40.43:3888       0.0.0.0:*               LISTEN      -              
tcp        0      0 0.0.0.0:2181            0.0.0.0:*               LISTEN  
```

Which works fine.
