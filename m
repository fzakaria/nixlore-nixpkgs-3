From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo still generate wrong cmake file
Date: Mon, 26 Sep 2016 16:25:52 +0000
Message-ID: <18978.c249621105@nixpkgs.nixlore.dev>
In-Reply-To: <18978@nixpkgs.nixlore.dev>
References: <18978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18978#issuecomment-249621105
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I put an extract of the cmake file on the first post, uploaded the full version right [here](https://gist.github.com/nico202/17e6bbc94cbe9de733ce184513fc26a4) now.

As you can see, the paths are repeated (like: $path//$path/lib), while the correct path (like: $path/lib) exists
