From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gettext: fix absolute path
Date: Sun, 13 Dec 2015 14:13:26 +0000
Message-ID: <11677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11677
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this situation recently:

```
/nix/store/fbv2v4wz1ic2s3nmz0b4ahb4irz6x28q-gettext-0.19.6/lib/gettext/project-id: line 74: /bin/pwd: No such file or directory
/nix/store/fbv2v4wz1ic2s3nmz0b4ahb4irz6x28q-gettext-0.19.6/lib/gettext/project-id: line 76: /bin/pwd: No such file or directory
/nix/store/fbv2v4wz1ic2s3nmz0b4ahb4irz6x28q-gettext-0.19.6/lib/gettext/project-id: line 74: /bin/pwd: No such file or directory
/nix/store/fbv2v4wz1ic2s3nmz0b4ahb4irz6x28q-gettext-0.19.6/lib/gettext/project-id: line 76: /bin/pwd: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11677
base-commit: a81e8c2e978cec3f878013fd7411bbca83ee8659
