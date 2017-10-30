From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using ACME certificates in Nginx: "At the moment you still have to restart Nginx after the ACME certs arrive."
Date: Mon, 30 Oct 2017 02:03:13 +0000
Message-ID: <30945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30945
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a quote from [the manual](https://nixos.org/nixos/manual/index.html#idm140737316179840):

> At the moment you still have to restart Nginx after the ACME certs arrive.

This looks like a todo item, but I couldn't find an issue for it, so I'm creating that issue here.

I also have a question: Does this mean you have to restart Nginx the *first* time to ACME certs arrive, or *every* time they renew? And do I understand correctly that this recurring manual task kind of defeats the purpose of using ACME while this issue is still open? (Should we update the manual in the meantime to clarify that the ACME feature isn't really usable yet?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30945
