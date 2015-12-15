From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The zip package is built without unicode support
Date: Tue, 15 Dec 2015 21:39:46 +0000
Message-ID: <11704.c164905630@nixpkgs.nixlore.dev>
In-Reply-To: <11704@nixpkgs.nixlore.dev>
References: <11704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11704#issuecomment-164905630
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg Thanks! This might've been related to some of the anamolies I experienced as well, e.g. when running the configure script it reported that unicode is not supported, but when building its test file myself manually it worked fine...
