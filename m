From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Fri, 17 Jan 2020 14:17:49 +0000
Message-ID: <63489.c575643632@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-575643632
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

baloo can indeed be disabled from the systemsettings (this has been the case for years) but it really isn't a system level setting as it very much depends on the individual users and a system level knob doesn't make much sense.

If anything this should belong in home-manager.

Once upstream transitions to systemd user sessions, it will be trivially easy to disable by masking the unit, but that doesn't mean we should do it here.
