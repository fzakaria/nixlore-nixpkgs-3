From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minitube: new package
Date: Mon, 01 Jun 2015 14:44:30 +0000
Message-ID: <8118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8118
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Minitube](flavio.tordini.org/minitube) is a pretty wrapper around (Phonon/)VLC for watching YouTube videos without having to deal with the human junkyard that is youtube.com.

Unfortunately, it doesn't work:
```
gnutls tls client error: cannot load trusted Certificate Authorities: An unimplemented or disabled feature has been requested.
gnutls tls session error: Certificate verification failure (0x0042)
gnutls tls session error:  * Certificate not verified
gnutls tls session error:  * Signer not found
core tls session error: TLS client session handshake error
http access error: cannot establish HTTP/TLS session
core input error: open of `https://r2---sn-cxab5jvh-cg06.googlevideo.com/<hilarious_cat_video>' failed
core input error: Your input can't be opened
core input error: VLC is unable to open the MRL 'https://r2---sn-cxab5jvh-cg06.googlevideo.com/<hilarious_cat_video>'. Check the log for details.
gnutls tls client error: cannot load trusted Certificate Authorities: An unimplemented or disabled feature has been requested.
Phonon error: "No active input"  Phonon::NormalError  
```
Any kind souls with knowledge?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8118
base-commit: d8e5067126703bdac53382237c26b905f917b64c
