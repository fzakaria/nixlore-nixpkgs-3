From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsbeuter: patch memory leak
Date: Thu, 14 Jan 2016 08:02:28 +0000
Message-ID: <12374.c171566930@nixpkgs.nixlore.dev>
In-Reply-To: <12374@nixpkgs.nixlore.dev>
References: <12374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12374#issuecomment-171566930
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for fixing and yes, didn't know that `fetchpatch` normalizes its output.
What is the correct way to get the hash of a `fetchpatch` url?
The derivation was building fine on my machine with `1qi71w...`, so I am wondering why it didn't complain about the hash being different. Do you know what is the cause?
