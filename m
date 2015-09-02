From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Wed, 02 Sep 2015 11:15:34 +0000
Message-ID: <9504.c137034990@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-137034990
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I believe that the original log file was lost when I restarted one of those Hydra builds. :disappointed: Unfortunately, Hydra destroys the original build log and stores only the one of the re-run -- which succeeded. Anyway, the the build says clearly "failed"; it doesn't say "timed out".
