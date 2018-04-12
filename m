From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncserver compilation failed
Date: Thu, 12 Apr 2018 10:17:10 +0000
Message-ID: <38830.c380752479@nixpkgs.nixlore.dev>
In-Reply-To: <38830@nixpkgs.nixlore.dev>
References: <38830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38830#issuecomment-380752479
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will start to modified requirements.txt of mozservices and when it will be release, it would be grate to change the version in :

So you're suggesting to wait until a new version of https://github.com/mozilla-services/mozservices is released?
How will this affect the use of WSGIProxy2 instead of WSGIProxy? The package requiring the latter is https://github.com/mozilla-services/server-syncstorage.

EDIT: both require WSGIProxy and must be updated to WSGIProxy2
