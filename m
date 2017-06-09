From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Fri, 09 Jun 2017 14:08:28 +0000
Message-ID: <26021.c307398866@nixpkgs.nixlore.dev>
In-Reply-To: <26021@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#issuecomment-307398866
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 This patch currently adds back the cygwin kernel you recently removed.  The intention was to allow cygwin to inherit 'unix' packages.  Perhaps 'unix' doesn't really make sense as a kernel family...  What do you think?
