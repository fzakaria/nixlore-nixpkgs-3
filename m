From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg-full: nvenc doesn't imply nonfree licensing
Date: Thu, 09 May 2019 18:37:34 +0000
Message-ID: <55442.c491018571@nixpkgs.nixlore.dev>
In-Reply-To: <55442@nixpkgs.nixlore.dev>
References: <55442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55442#issuecomment-491018571
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"We are not certain" doesn't sound too convincing. 

https://devtalk.nvidia.com/default/topic/1015990/video-codec-sdk/lgpl-ffmpeg-and-nvenc-in-a-closed-source-commercial-application-/

I'd say the LICENSE file is obsolete, since they take care of all the nonfree stuff in the configure script and it allows to enable nvenc in a LGPL setting.
