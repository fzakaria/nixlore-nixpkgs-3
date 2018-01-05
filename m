From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl is broken (hardware.opengl.extraOptions = [ intel-ocl ] )
Date: Fri, 05 Jan 2018 00:39:51 +0000
Message-ID: <31557.c355441221@nixpkgs.nixlore.dev>
In-Reply-To: <31557@nixpkgs.nixlore.dev>
References: <31557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31557#issuecomment-355441221
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regression was introduced by 9fa8f3ed0d3cb32c5fdf6fe8e4aff46ee2df842c.

According to the [RPM v4.14 release notes][rn], a lot of enhancements were made to package signature checking. Quite possibly it's now more strict, and has begun rejecting signature errors it previously ignored or didn't detect.

[rn]: http://rpm.org/wiki/Releases/4.14.0
