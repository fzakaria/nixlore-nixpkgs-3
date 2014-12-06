From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Sat, 06 Dec 2014 22:17:37 +0000
Message-ID: <5236.c65916381@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-65916381
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we're doing what most distros do in this case: do not depend on that loosely coupled tool. IMHO most users will never need extract option. By "overkill" I meant that it can be done, but IMO there are much pressing problems. Feel free to implement is as an option if you feel this is important for you.

@aragnon: again, be less aggressive and more constructive, please.
