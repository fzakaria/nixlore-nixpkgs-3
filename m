From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 5.7 fails to build recently
Date: Tue, 27 Feb 2018 12:53:59 +0000
Message-ID: <35692.c368863974@nixpkgs.nixlore.dev>
In-Reply-To: <35692@nixpkgs.nixlore.dev>
References: <35692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35692#issuecomment-368863974
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Indeed, if I try that I get the following output still:

```
-- Running cmake version 3.10.2                                                                                                                                                                                                                                                
-- Could NOT find Git (missing: GIT_EXECUTABLE)                                                                                                                                                                                                                                
-- Configuring with MAX_INDEXES = 64U                                                                                                                                                                                                                                          
-- The C compiler identification is GNU 7.3.0                                                                                                                                                                                                                                  
-- The CXX compiler identification is GNU 7.3.0                                                                                                                                                                                                                                
-- Check for working C compiler: /nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0/bin/gcc                                                                                                                                                                         
-- Check for working C compiler: /nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0/bin/gcc -- works                                                                                                                                                                
-- Detecting C compiler ABI info                                                                                                                                                                                                                                               
-- Detecting C compiler ABI info - done                                                                                                                                                                                                                                        
-- Detecting C compile features                                                                                                                                                                                                                                                
-- Detecting C compile features - done                                                                                                                                                                                                                                         
-- Check for working CXX compiler: /nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0/bin/g++                                                                                                                                                                       
-- Check for working CXX compiler: /nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0/bin/g++ -- works         
```
