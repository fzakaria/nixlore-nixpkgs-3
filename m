From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] palemoon: init at 27.0.3
Date: Fri, 13 Jan 2017 10:48:55 +0000
Message-ID: <21726.c272414843@nixpkgs.nixlore.dev>
In-Reply-To: <21726@nixpkgs.nixlore.dev>
References: <21726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21726#issuecomment-272414843
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the source gets copied into the build dir in /tmp/ anyway, so you can `chmod u+w` and `sed` it as you wish in, say, `postPatch`.
