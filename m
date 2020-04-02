From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: "Selected IO plugins do not cover the following components: account_reg." (with fix)
Date: Thu, 02 Apr 2020 12:34:45 +0000
Message-ID: <76270.c607818640@nixpkgs.nixlore.dev>
In-Reply-To: <76270@nixpkgs.nixlore.dev>
References: <76270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76270#issuecomment-607818640
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good to have an ability *not* to modify custom plugin list when something like this happens. Maybe add a new `additionalPlugins` option, or providing the "default" list of plugins somewhere...
