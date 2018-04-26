From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Thu, 26 Apr 2018 16:50:44 +0000
Message-ID: <39476.c384711943@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384711943
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah feel free to revert it! I just didn’t think it was worth keeping a failing test that works only 50% of the time. Chromium is probably a special case though..
