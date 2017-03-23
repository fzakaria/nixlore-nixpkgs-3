From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS image for Google Compute Engine fails to build
Date: Thu, 23 Mar 2017 20:04:45 +0000
Message-ID: <23973.c288843717@nixpkgs.nixlore.dev>
In-Reply-To: <23973@nixpkgs.nixlore.dev>
References: <23973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23973#issuecomment-288843717
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We solved the issue with the azure images by using rsync instead of cp: See 097ef6e435d5b3fcde92e67abbaaaaaf05c0723d
