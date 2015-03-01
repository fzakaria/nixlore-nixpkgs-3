From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Resume from Hibernation Fails
Date: Sun, 01 Mar 2015 17:53:34 +0000
Message-ID: <6617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6617
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to resume from hibernation since 3bcd3ed01 and 448c6fc317 (I tried setting the resumeDevice to /dev/sdb3 and leaving it empty). Reverting these commits and using the device major and minor numbers works for me. It would be great to restore the option to specify the resumeDevice by major and minor numbers and also to support specifying the device by path. 

@abbradar have you got some thought on this?

Related to #5219 #4995

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6617
