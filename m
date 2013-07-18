From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google talk plugin screensharing
Date: Thu, 18 Jul 2013 14:53:36 +0000
Message-ID: <383.c21189043@nixpkgs.nixlore.dev>
In-Reply-To: <383@nixpkgs.nixlore.dev>
References: <383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383#issuecomment-21189043
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to work with chromium (thanks @chaoflow!) :

chromium.enableGoogleTalkPlugin = true;
