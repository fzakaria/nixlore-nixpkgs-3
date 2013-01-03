From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding the ipe editor.
Date: Thu, 03 Jan 2013 14:48:19 +0000
Message-ID: <242.c11845836@nixpkgs.nixlore.dev>
In-Reply-To: <242@nixpkgs.nixlore.dev>
References: <242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242#issuecomment-11845836
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. The problem is I'm not really sure which way is better (e.g. some may miss their custom packages)... but on NixOS I suppose the default should be to wrap the binary to use the configure-time instance of texlive-core.
