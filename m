From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia: support application profiles
Date: Sun, 19 Feb 2017 16:47:13 +0000
Message-ID: <22666.c280931139@nixpkgs.nixlore.dev>
In-Reply-To: <22666@nixpkgs.nixlore.dev>
References: <22666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22666#issuecomment-280931139
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this seems at least to fix profiles in nvidia-settings so let's just merge and leave it to someone who uses the feature to test it fully. Pushed with a fix for profiles' path that settings were complaining about.
