From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add postsrsd daemon and NixOS module for it
Date: Sun, 10 Jan 2016 05:02:45 +0000
Message-ID: <12292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12292
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postsrsd is an SRS rewriting daemon for `postfix`. It can be plugged into `postfix` easily just as per documentation:

```
sender_canonical_maps = tcp:127.0.0.1:10001
sender_canonical_classes = envelope_sender
recipient_canonical_maps = tcp:127.0.0.1:10002
recipient_canonical_classes= envelope_recipient,header_recipient
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12292
base-commit: 92a28dd4bbade02bfc1c52969ce01ded4c2b042e
