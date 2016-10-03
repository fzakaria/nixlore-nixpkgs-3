From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-fonts: init at 2016-10-06
Date: Mon, 03 Oct 2016 15:21:20 +0000
Message-ID: <19080.c251136003@nixpkgs.nixlore.dev>
In-Reply-To: <19080@nixpkgs.nixlore.dev>
References: <19080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19080#issuecomment-251136003
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the response I got from the author of input font:

> On Sun, Oct 2, 2016 at 3:05 AM, Jörg Thalheim <joerg@higgsboson.tk
> <mailto:joerg@higgsboson.tk>> wrote:
>
> ```
> On Sat, Oct 1, 2016 at 4:45 AM, Jörg Thalheim <joerg@higgsboson.tk
> <mailto:joerg@higgsboson.tk>> wrote:
> 
>     Hi,
> 
>     I am a maintainer of the linux distribution NixOS.
> 
>     We want to include a package, which makes your font usable in
> 
>     our system
>     (https://github.com/NixOS/nixpkgs/pull/19080#issuecomment-250840189
>     <https://github.com/NixOS/nixpkgs/pull/19080#issuecomment-250840189>).
> 
>     However it is unclear whether we are allowed to redistribute an
>     unmodified version of your font.
> 
>     We need this because our infrastructure mirrors all sources.
> 
>     The license for private use would be preserved by this.
> 
>     If so could please include a statement on your web page?
> 
> 
>     Thanks Jörg Thalheim.
> 
> 
> 
> On 2016-10-02 04:16, David Jonathan Ross wrote:
> ```
>
> > ```
> > Hi Jörg,
> > 
> > Thanks for e-mailing!
> > 
> > Unfortunately, Input’s private use license does not allow for
> > redistribution. Our thinking behind this is that we didn't want
> > Input to be downloadable from any website, but rather for users
> > to come to ours where they can learn more about the design
> > <http://input.fontbureau.com/info> and customize their own
> > version <http://input.fontbureau.com/preview>.
> > 
> >     We need this because our infrastructure mirrors all sources.
> >     The license for private use would be preserved by this. 
> > 
> > 
> > I am happy to hear you would like to incorporate Input into NixOS
> > and I can try to arrange a custom license for you to do that. 
> > 
> > I'm sorry that I'm not familiar with how NixOS is structured.
> > Does this mean that the the files would be available on a public
> > server, searchable/downloadable by anyone? By "preserving the
> > license", do you mean that the same license file would be
> > distributed with the fonts from your mirror?
> > ```
>
> ```
> Usually we have build servers, which build and package programs.
> In your case, we will disable this method, so that if a user tries
> to install the package describing your font, it will download it
> directly from your side.
> So what we are providing is an installation procedure to use your
> font in our system.
> Usually we cache source files, where our package manager will
> fallback to our cache in case your site is down.
> This would fall under redistribution - however I just noticed that
> in case the license field is set to proprietary our server will
> not cache it.
> 
> This would also mean, that the package would be searchable in our
> package list for example on this page:
> https://nixos.org/nixos/packages.html
> <https://nixos.org/nixos/packages.html>
> Note that this list also contains the link to the homepage, where
> the project is originated, as well as the license.
> ```
>
> > ```
> > If it is possible for you to embed the fonts instead (like in an
> > app), I do offer app licenses available for purchase at
> > djr.com/input <http://djr.com/input> for as little as $10 per style.
> > 
> > I don't mean to cause licensing headaches for you, and I
> > appreciate you helping me to understand how you would like to use
> > the typeface.
> > ```
>
> ```
> This was a request by a user, who also provided the installation
> procedure. This font can be then optionally installed (like from
> an appstore) as a system font.
> ```
>
> > ```
> > Cheers!
> > David
> > ```
On 2016-10-03 15:52, David Jonathan Ross wrote:

> ```
> This would fall under redistribution - however I just noticed that
> in case the license field is set to proprietary our server will
> not cache it. 
> ```
>
> Great! I don't think there's any issue then.
>
> ```
> Note that this list also contains the link to the homepage, where
> the project is originated, as well as the license.
> ```
>
> I'm happy to hear that these are included in the listing. Thank you!
>
> Thanks again for asking about the license. If you are able to send a
> screenshot, I'm curious to see how Input looks in the NixOS
> environment! :-)
