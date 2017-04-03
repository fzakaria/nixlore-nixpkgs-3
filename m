From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consul version shows as unknown
Date: Mon, 03 Apr 2017 21:32:46 +0000
Message-ID: <24606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24606
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17.03:

```
# consul --version
Consul unknown-unknown
```

This is potentially problematic as consul may use the version number of peers to make decisions.

Why is this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24606
