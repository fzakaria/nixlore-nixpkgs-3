From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Switch to kde 4.14 and remove 4.12
Date: Thu, 09 Oct 2014 18:50:40 +0000
Message-ID: <4436.c58558627@nixpkgs.nixlore.dev>
In-Reply-To: <4436@nixpkgs.nixlore.dev>
References: <4436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4436#issuecomment-58558627
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, I didn't realize that `kde4_next` is a dead name. So let's create `kde_latest` as a replacement, so we can accomodate future kde5 stuff :-) Or perhaps later when we do have some kde5.
