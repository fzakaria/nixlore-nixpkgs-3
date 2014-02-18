From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Tue, 18 Feb 2014 06:44:11 +0000
Message-ID: <1455.c35356983@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-35356983
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I forgot, patching isn't necessary, just wrapping is enough. I see this case is a bit different than e.g. app-menu icon cache (for which I see no better way than re-generating as upstream supposes).
