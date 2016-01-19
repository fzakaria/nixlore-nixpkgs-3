From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix compilation on SmartOS/Illumos
Date: Tue, 19 Jan 2016 15:19:27 +0000
Message-ID: <12477.c172885208@nixpkgs.nixlore.dev>
In-Reply-To: <12477@nixpkgs.nixlore.dev>
References: <12477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12477#issuecomment-172885208
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, empty list gets converted to empty string. It's rather unfortunate.
