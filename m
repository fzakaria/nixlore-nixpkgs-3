From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for OS X in Haskell OpenGL packages
Date: Mon, 28 Jan 2013 18:45:24 +0000
Message-ID: <227.c12797015@nixpkgs.nixlore.dev>
In-Reply-To: <227@nixpkgs.nixlore.dev>
References: <227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227#issuecomment-12797015
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been fixed by commits e460a3f37c6720e608fabb96357ae48d91f247ae, c924e051b69778d4f94c44195cec0fec5c9bf62c,  4a3904f82cb2b5cbd815755576cb66c4ba962ce2, and 07cdc02266e3854d914c966d0746fb29dcae8ba7. OpenGL-related application now build fine on MacOS X -- including the Haskell Platform. 

Thanks a lot to aristidb for helping to figure this out!
