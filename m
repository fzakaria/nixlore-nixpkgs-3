From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Include the manual on tty8 in default config?
Date: Mon, 12 Oct 2015 14:46:52 +0000
Message-ID: <10354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10354
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

having the manual available on tty8 is very useful during the installation. It would be almost as useful to have it in the installed system as well. I suppose this option would be simple enough to disable for users that do not want it, but might help new users tremendously (I missed it).

<pre>
  services.nixosManual.showManual = true;
</pre>

Maybe even have the same hint as in the installation environment printed out on console until the user disables it (so people are reminded that they have the manual available on tty8 at all times)?

Another option would maybe be to have a text based browser like links or w3w installed per default, so nixos-help works out of the box on a freshly installed system?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10354
