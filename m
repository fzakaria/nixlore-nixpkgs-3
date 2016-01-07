From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipseWithPlugins: lazier evaluation
Date: Thu, 07 Jan 2016 12:53:43 +0000
Message-ID: <12189.c169655652@nixpkgs.nixlore.dev>
In-Reply-To: <12189@nixpkgs.nixlore.dev>
References: <12189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12189#issuecomment-169655652
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we very rarely want `readFile` in the average package. The change looks good to me, thanks!
