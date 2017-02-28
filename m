From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Feb 2017 19:57:04 +0000
Message-ID: <22098.c283144998@nixpkgs.nixlore.dev>
In-Reply-To: <22098@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#issuecomment-283144998
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using it over the last few days to do some intro-to-swift exercises, and can confirm that the basic functionality does seem to work: `swift build` and `swift test` on simple packages, and the swift lldb REPL.  I don't yet know how to use the swift repl in a way that makes things like `import Foundation` work.
