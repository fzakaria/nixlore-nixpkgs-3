From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: move darwin ad hoc code to darwin patch
Date: Fri, 24 Aug 2018 08:53:27 +0000
Message-ID: <45512.c415696828@nixpkgs.nixlore.dev>
In-Reply-To: <45512@nixpkgs.nixlore.dev>
References: <45512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45512#issuecomment-415696828
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou The patch has hardcoded line numbers, it's very likely the line numbers need to be updated. If that is the case, moving the patch from general to Darwin specific will fix the Linux build, but will break the Darwin build.
