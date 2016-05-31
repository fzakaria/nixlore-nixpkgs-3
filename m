From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnulib is broken on darwin
Date: Tue, 31 May 2016 09:41:14 +0000
Message-ID: <15849.c222640753@nixpkgs.nixlore.dev>
In-Reply-To: <15849@nixpkgs.nixlore.dev>
References: <15849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15849#issuecomment-222640753
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin thanks for bringing this up. 

I just wrote to the gnulib-bug mailing list. I will link the email here as soon as it shows up on the archives page. 

> Once we fix this, I think we should also revert #15754, as I don't think it's the correct fix for this issue (program_name should in principle not be libpipeline, even though that will fix the linkage).

Yes, it isn't pretty. I would also like to see that go. At the time it was the best I could do to get rid of this rather big blocking issue (considering how man-db needs libpipleine)

I would be willing to help out but it is unlikely that I will manage to find time before next week.
