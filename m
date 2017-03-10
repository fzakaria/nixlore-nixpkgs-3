From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Fri, 10 Mar 2017 14:31:45 +0000
Message-ID: <23661.c285682982@nixpkgs.nixlore.dev>
In-Reply-To: <23661@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#issuecomment-285682982
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, does the updated PR do what you want? I'd have thought that the inconvenience for the user experience (having to turn on a knob for cleanup) would be more important than the added `mkdir && rmdir` incurred by non-dhparams-users.
