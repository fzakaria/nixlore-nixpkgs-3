From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cassandra does not connect to service
Date: Fri, 23 Nov 2018 14:38:26 +0000
Message-ID: <50954.c441257087@nixpkgs.nixlore.dev>
In-Reply-To: <50954@nixpkgs.nixlore.dev>
References: <50954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50954#issuecomment-441257087
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ss -tlp
State           Recv-Q           Send-Q                           Local Address:Port                                  Peer Address:Port                                                      
LISTEN          0                5                                    127.0.0.1:ipp                                        0.0.0.0:*               users:(("cupsd",pid=1030,fd=7))           
LISTEN          0                5                                        [::1]:ipp                                           [::]:*               users:(("cupsd",pid=1030,fd=6))           
LISTEN          0                128                         [::ffff:127.0.0.1]:afs3-fileserver                                  *:*               users:(("java",pid=960,fd=173))           
LISTEN          0                50                          [::ffff:127.0.0.1]:43771                                            *:*               users:(("java",pid=960,fd=71))            
LISTEN          0                50                          [::ffff:127.0.0.1]:7199                                             *:*               users:(("java",pid=960,fd=70))            
LISTEN          0                50                          [::ffff:127.0.0.1]:apani1                                           *:*               users:(("java",pid=960,fd=190)) 
```
