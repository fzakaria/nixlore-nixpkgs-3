From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: Stop crashing when trying to open dialog boxes
Date: Mon, 20 May 2019 12:16:28 +0000
Message-ID: <61738.c493961833@nixpkgs.nixlore.dev>
In-Reply-To: <61738@nixpkgs.nixlore.dev>
References: <61738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61738#issuecomment-493961833
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS: this seems to work (open/save dialog boxes do not crash).

There is still this warning (missing dconf?):
> GLib-GIO-Message: 12:12:52.188: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.

Thanks.
