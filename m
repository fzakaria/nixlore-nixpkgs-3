From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Case-sensitivity of package name
Date: Mon, 15 Sep 2014 18:50:03 +0000
Message-ID: <4099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4099
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed `nix-env` is currently case-sensitive on the package name. It took me some time to notice some packages because of the presence of uppercase characters in their name.
When no package matches a given name case-sensitively, it would be great to at least suggest case corrections, or even look for case-insensitive matches. What do you think ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4099
