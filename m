From: "damienleone" <damienleone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Mon, 06 Aug 2018 21:39:22 +0000
Message-ID: <39149.c410861405@nixpkgs.nixlore.dev>
In-Reply-To: <39149@nixpkgs.nixlore.dev>
References: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149#issuecomment-410861405
X-GitHub-Login: damienleone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For proper XCB support.  We use xcb_glx_query_version and xcb_glx_query_version_reply from that library.
