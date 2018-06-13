From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Wed, 13 Jun 2018 19:09:06 +0000
Message-ID: <41940.c397051885@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397051885
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'm not sure what to set the package's "version" to, though. 

In such cases we typically set the version to the git revision's date and mark it as unstable, like 
`version = "unstable-20180613";`
