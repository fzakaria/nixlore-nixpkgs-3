From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Fri, 08 May 2020 05:59:07 +0000
Message-ID: <86494.c625646452@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-625646452
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixed archive logs  (paths)
```
/var/lib/zeek/logs                                                                                                                       
├── 2020-05-07                                                                                                                           
│   ├── conn.23:57:24-00:00:00.log.gz                                                                                                    
│   ├── conn-summary.23:57:24-00:00:00.log.gz                                                                                            
│   ├── dns.23:57:40-00:00:00.log.gz                                                                                                     
│   ├── files.23:58:54-00:00:00.log.gz                                                                                                   
│   ├── http.23:58:54-00:00:00.log.gz                                                                                                    
│   ├── known_services.23:57:30-00:00:00.log.gz                                                                                          
│   ├── loaded_scripts.23:57:21-00:00:00.log.gz
│   ├── packet_filter.23:57:21-00:00:00.log.gz
│   ├── reporter.23:57:31-00:00:00.log.gz
│   ├── ssh.23:58:07-00:00:00.log.gz
│   ├── ssl.23:57:29-00:00:00.log.gz
│   ├── stats.23:57:21-00:00:00.log.gz
│   └── weird.23:57:21-00:00:00.log.gz
└── current
    ├── capture_loss.log
    ├── conn.log
    ├── dns.log
```
