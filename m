From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_plugins_good doesn't have libsoup support
Date: Tue, 13 Jan 2015 21:50:45 +0000
Message-ID: <5749.c69827304@nixpkgs.nixlore.dev>
In-Reply-To: <5749@nixpkgs.nixlore.dev>
References: <5749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5749#issuecomment-69827304
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- For gst-1 the logs show libsoup is detected and used,
- for gst-0.10 it isn't in `buildInputs`.
