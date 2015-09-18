From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Fri, 18 Sep 2015 09:19:58 +0000
Message-ID: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble starting virtualbox guests when running linux 3.18 (default kernel). Sometimes I cannot start them at all and I get this error:

```
The VM session was aborted.

Result Code: 
NS_ERROR_FAILURE (0x80004005)
Component: 
SessionMachine
Interface: 
ISession {7844aa05-b02e-4cdd-a04f-ade4a762e6b7}
```

But other times the VM starts but then the system (including my host) might hard lock up (SysRq+REISUB doesn't even work).

I think I saw some comments about this issue on github, but I cannot find it now.

Using linux 4.1 seems to work. But I've done insufficient testing to be certain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9912
