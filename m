From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bazel package
Date: Tue, 28 Jul 2015 06:13:33 +0000
Message-ID: <9008.c125463547@nixpkgs.nixlore.dev>
In-Reply-To: <9008@nixpkgs.nixlore.dev>
References: <9008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9008#issuecomment-125463547
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington #9011 adds 3.0.0-alpha3.1 but bazel depends on, and vendors the jar for, 3.0.0-alpha3.  I don't know if the jar for 3.0.0-alpha3 will work with the native code for 3.0.0-alpha3.1, and the effort required to find out if it does doesn't seem appropriate for the reward. I'd rather wait til the official protobuf-3.0.0 comes out and bump bazel then.
