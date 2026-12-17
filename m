From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.icalendar: 7.3.2 -> 7.3.3
Date: Thu, 17 Dec 2026 11:47:17 +0000
Message-ID: <603590.c7804910877@nixpkgs.nixlore.dev>
In-Reply-To: <603590@nixpkgs.nixlore.dev>
References: <603590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603590#issuecomment-7804910877
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · beedcf3d7fa270cb546a729555d16dfe460ea30e → 6792dc36a88792e54b8c4138e8329879416499c8

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base beedcf3d7fa270cb546a729555d16dfe460ea30e --head 0098018506905fbc53b003e43c5e90624ccff5bc --patch 0098018506905fbc53b003e43c5e90624ccff5bc...6792dc36a88792e54b8c4138e8329879416499c8
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 64 packages
- `autosuspend.tests.autosuspend`
- `autosuspend`
- `calcure`
- `calendar-cli.tests.radicale`
- `calendar-cli`
- `clockenstein`
- `confy`
- `errands`
- `froide-govplan.tests.froide-govplan`
- `froide-govplan`
- `froide`
- `gtg`
- `home-assistant-custom-components.calendar_export`
- `home-assistant-custom-components.waste_collection_schedule`
- `ical2orgpy`
- `icalendar-anonymizer`
- `ics-query`
- `inventree.tests.nixos`
- `inventree`
- `khal`
- `mutt-ics`
- `netboxPlugins.netbox-notices`
- `open-web-calendar.tests.open-web-calendar`
- `open-web-calendar`
- `pimsync`
- `plann.tests`
- `plann`
- `python313Packages.bokeh-sampledata`
- `python313Packages.caldav`
- `python313Packages.django-ical`
- `python313Packages.django-scheduler`
- `python313Packages.hvplot`
- `python313Packages.icalendar-compatibility`
- `python313Packages.icalendar-searcher`
- `python313Packages.icalendar`
- `python313Packages.icalevents`
- `python313Packages.intake`
- `python313Packages.mergecal`
- `python313Packages.recurring-ical-events`
- `python313Packages.x-wr-timezone`
- `python314Packages.bokeh-sampledata`
- `python314Packages.caldav`
- `python314Packages.django-ical`
- `python314Packages.django-scheduler`
- `python314Packages.hvplot`
- `python314Packages.icalendar-compatibility`
- `python314Packages.icalendar-searcher`
- `python314Packages.icalendar`
- `python314Packages.icalevents`
- `python314Packages.intake`
- `python314Packages.mergecal`
- `python314Packages.recurring-ical-events`
- `python314Packages.x-wr-timezone`
- `tandoor-recipes.tests.tandoor-recipes-media`
- `tandoor-recipes.tests.tandoor-recipes-script-name`
- `tandoor-recipes.tests.tandoor-recipes`
- `tandoor-recipes`
- `tests.home-assistant-components.caldav`
- `timeline`
- `todoman`
- `topydo`
- `xandikos.tests.xandikos`
- `xandikos`
- `yokadi`
