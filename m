From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: not enough disk space error during upgrading to 18.09 causes all historical builds unbootable
Date: Sun, 21 Oct 2018 20:03:32 +0000
Message-ID: <48793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48793
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to reproduce this exactly. 
But I had an error like not enough disk space while upgrading to 18.09 from 18.03. Then I closed my laptop without shutting down or rebooting. When I opened it again, I got the error "The screen locker is broken...Afterwards switch back to the running session". I ignored that and rebooted it only to find out I couldn't boot into any of the previous builds. It always fails to load the network module and x11 server among other things. The display manager cannot be loaded and I am stuck at entering login and password, which is basically an infinite loop. 

How can I safely recover the previous build? 
How is that possible that an upgrade corrupts earlier builds? I chose to use NixOS because I thought it was safe to change the os.  

Any advice will be appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48793
