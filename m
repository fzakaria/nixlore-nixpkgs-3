From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput missing libwacom dep
Date: Fri, 26 Feb 2016 05:23:01 +0000
Message-ID: <13476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13476
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking for LIBWACOM... no
configure: error: Package requirements (libwacom >= 0.12) were not met:

No package 'libwacom' found
```

In the unstable tree. Fixed here by using :
https://gist.github.com/heydojo/60a24f8944eef01935a0

@wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13476
