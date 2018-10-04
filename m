From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: port to gtk3
Date: Thu, 04 Oct 2018 01:53:24 +0000
Message-ID: <46613.c426859541@nixpkgs.nixlore.dev>
In-Reply-To: <46613@nixpkgs.nixlore.dev>
References: <46613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46613#issuecomment-426859541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46613&attempt_id=228ede19-8f70-4d22-9925-d0f8ac5bbaf9)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python"
/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python"
/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3...
wrapping `/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/bin/.xpra_browser-wrapped'...
wrapping `/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/bin/.xpra_launcher-wrapped'...
wrapping `/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/bin/.xpra-wrapped'...
wrapping `/nix/store/alqrdb1cd80f8n1g0fw8h31zqrdgai4n-xpra-2.3.3/bin/.xpra_signal_listener-wrapped'...
```
