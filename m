From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Tue, 12 Feb 2019 12:14:10 +0000
Message-ID: <54627.c462736971@nixpkgs.nixlore.dev>
In-Reply-To: <54627@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#issuecomment-462736971
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now also includes a NixOS module to run waybar as systemd service. 

@primeos I am interested in implement sway's recommed [systemd integration](https://github.com/swaywm/sway/wiki/Systemd-integration) in NixOS. Any feedback to this module would be welcome, especially on how to pass the ```SWAYSOCK``` variable to waybay and others (without a call to ```systemctl --user import-environment ...```).
