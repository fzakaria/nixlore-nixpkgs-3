From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ClamAV/clamscan doesn't work
Date: Sun, 15 Jan 2017 14:43:23 +0000
Message-ID: <21006.c272699468@nixpkgs.nixlore.dev>
In-Reply-To: <21006@nixpkgs.nixlore.dev>
References: <21006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21006#issuecomment-272699468
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, wait... it does work now (on master)!. Freshclam spent 45 minutes downloading main.cvd at ~40 kbps (slow!). At that point I thought it was done. But it wasn't done until about 1 hour. Now I can run "clamscan -r /" successfully.

I'll cherry-pick to the release branch, test and push.
