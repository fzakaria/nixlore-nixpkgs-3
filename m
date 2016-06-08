From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start gdm with gnome 3.20
Date: Wed, 08 Jun 2016 08:40:20 +0000
Message-ID: <16063.c224525791@nixpkgs.nixlore.dev>
In-Reply-To: <16063@nixpkgs.nixlore.dev>
References: <16063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16063#issuecomment-224525791
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Please use `journalctl -l` next time to uncut the lines.

Are you sure this is not an issue with your own configuration? The gnome 3.20 gdm test passes.
