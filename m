From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk can't install on macOS
Date: Wed, 15 Nov 2017 11:19:48 +0000
Message-ID: <31679.c344563320@nixpkgs.nixlore.dev>
In-Reply-To: <31679@nixpkgs.nixlore.dev>
References: <31679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31679#issuecomment-344563320
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was because some SDK commands when ran on a guest tried (and failed) to import compute-engine libraries - I don't remember which ones exactly though. Maybe we should make it a conditional dependency for Linux? 
-- 
Nikolay.
