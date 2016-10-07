From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Mutt" message transmission error
Date: Fri, 07 Oct 2016 01:51:44 +0000
Message-ID: <19316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Technical details

When I send an E-mail using the "Mutt", I will receive an error message such as the following.
Message transmission error. Child process has been completed in 127 (Exec error.).
14 line with an error in the /home/user_name/.mutt/muttrc:
set smtp_url = 'smtps: //user_name@gmail.com: password@smtp.gmail.com: 465 /'
: Unknown command
source: error in /home/pure/.mutt/muttrc
sh: ispell: not found command.
- System: (NixOS: `16.09`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19316
