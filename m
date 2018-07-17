From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Tue, 17 Jul 2018 17:30:14 +0000
Message-ID: <43680.c405662749@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-405662749
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't merge this! It looks for a file in the mono installation whenever it tries to build a project, but it's not there. I'm not sure where that file is supposed to come from.
