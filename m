From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Tue, 12 Jul 2016 18:06:00 +0000
Message-ID: <16752.c232129820@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232129820
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refreshed my memory a bit and got feedback from @svanderburg (https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-232099394). At this point I'm thinking we shouldn't _replace_ android-studio with the FHS variant (like this PR does), but if anything, add it on the side (android-studio-fhs?).

Thoughts?
