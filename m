From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs not starting
Date: Sun, 05 Nov 2017 11:39:19 +0000
Message-ID: <31084.c341966681@nixpkgs.nixlore.dev>
In-Reply-To: <31084@nixpkgs.nixlore.dev>
References: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084#issuecomment-341966681
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, I have to reopen this. On my second host the above fix does not work.

It still complains that the `MANIFEST-0000321` file is corrupted... I tried to `cat` that file - it is empty!

---

For testing, I moved it out of the `datastore` (to `/tmp`) - then it complains that `MANIFEST-000000` does not exist. So that isn't a fix apparently.

---

ipfs version 0.4.11
