From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.cleanTmpDir=true` removes files in /tmp too late
Date: Wed, 01 Feb 2017 18:08:20 +0000
Message-ID: <4825.c276733862@nixpkgs.nixlore.dev>
In-Reply-To: <4825@nixpkgs.nixlore.dev>
References: <4825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4825#issuecomment-276733862
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Awesome; maybe we want to add this conditionally when `boot.cleanTmpDir` is enabled to workaround the situation?
