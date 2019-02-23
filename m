From: "EvilFreelancer" <EvilFreelancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mix incompatbile Qt library after commit af6b20c (release 18.09)
Date: Sat, 23 Feb 2019 23:45:01 +0000
Message-ID: <55994.c466713272@nixpkgs.nixlore.dev>
In-Reply-To: <55994@nixpkgs.nixlore.dev>
References: <55994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55994#issuecomment-466713272
X-GitHub-Login: EvilFreelancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also has same issue after upgrade, how to reproduce (upgrade then login to kde and exec un konsole):
```
~ $ kactivitymanagerd status
The service is running, version:
~ $ kactivitymanagerd stop
Service not running
Service stopped
~ $ kactivitymanagerd start
Cannot mix incompatible Qt library (version 0x50b01) with this library (version 0x50b03)
Service started, version:
```
