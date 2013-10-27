From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: command_not_found_handle() gives inaccurate hint on how to install "gpg"
Date: Sun, 27 Oct 2013 08:44:33 +0000
Message-ID: <1126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1126
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before installing gnupg on my system, typing `gpg` at the command line results in the usual message telling me I don't have the package, but I can install it with one of the following:

```
 `nix-env -i gnupg`
 `nix-env -i gnupg1compat`
```

After installing gnupg and typing `gpg`, I get the same error message. Shouldn't the recommendation be changed if the gnupg package doesn't actually provide `gpg`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1126
