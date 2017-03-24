From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm fails to start on 17.03, master
Date: Fri, 24 Mar 2017 00:02:13 +0000
Message-ID: <24246.c288896287@nixpkgs.nixlore.dev>
In-Reply-To: <24246@nixpkgs.nixlore.dev>
References: <24246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24246#issuecomment-288896287
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the test should actually finish after 900 times of ('check OCR' + 1 second sleep), which means at least 15 minutes (which I certainly didn't wait for 😇).

I don't have the fastest test machine, but it was over 40 minutes. It is fixed on the release branch now. I am pushing it to master with your improved test after I check if this also fixes the Plasma test failure. If you wanted to make a PR to master for a faster-failing test, that would be most welcome!
