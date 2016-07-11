From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-developer-bin: fix hashes
Date: Mon, 11 Jul 2016 15:07:25 +0000
Message-ID: <16860.c231763000@nixpkgs.nixlore.dev>
In-Reply-To: <16860@nixpkgs.nixlore.dev>
References: <16860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16860#issuecomment-231763000
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should move `generate_sources.rb` to other repository. I also working on experimental semi-auto updater:
https://gist.github.com/taku0/1c35ef1683bafc65ec63379dc331e6a8
This script does everything except manual testing and creating pull request when invoked from cron. This script should also go to the other repository.
