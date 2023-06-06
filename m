From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please also check the log file at "/dev/null" for additional information.
Date: Tue, 06 Jun 2023 11:34:51 +0000
Message-ID: <44348.c1578556350@nixpkgs.nixlore.dev>
In-Reply-To: <44348@nixpkgs.nixlore.dev>
References: <44348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44348#issuecomment-1578556350
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We want the default log to stderr (systemd journal in our case), but we don't want an additional log file.

Using the `/dev/stderr` file should generally work for such purposes, but I haven't looked if there could be a problem in *this* case.

EDIT: though the "check the log file" message wouldn't improve much by that.
